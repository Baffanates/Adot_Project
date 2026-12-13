import Image from 'next/image'
import Link from 'next/link'
import { useRouter } from 'next/router'
import Head from 'next/head'

export default function Home() {
  const router = useRouter()

  return (
    <main className=''>
      <Head>
        <title>Error</title>
      </Head>
      <div className='text-gray-600'>
        <p>An error has occured</p>
      </div>
    
    </main>
  )
}
